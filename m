From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 19:48:28 +0000
Message-ID: <601763.c7679172498@nixpkgs.nixlore.dev>
In-Reply-To: <601763@nixpkgs.nixlore.dev>
References: <601763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763#issuecomment-7679172498
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a few tests to disable on aarch64-darwin:

```
[614](https://github.com/Hal223/nixpkgs-review-gha/actions/runs/49149156410/job/151191908986#step:6:6616)
         > failures:
         >     workspace_server::host::root::tests::file_operations
         >     workspace_server::host::workspace::tests::language_servers_hear_of_the_files_the_workspace_changes
         >     workspace_server::host::workspace::tests::open_documents_follow_a_rename_and_survive_a_delete
```
