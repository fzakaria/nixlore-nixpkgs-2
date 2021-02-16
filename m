From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: guard desktop file removal
Date: Tue, 16 Feb 2021 07:13:01 +0000
Message-ID: <113189.c779637527@nixpkgs.nixlore.dev>
In-Reply-To: <113189@nixpkgs.nixlore.dev>
References: <113189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113189#issuecomment-779637527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should this fail? ``rm -f`` shouldn't care about missing files.

```
       -f, --force
              ignore nonexistent files and arguments, never prompt
```
