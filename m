From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python/pythonNamespacesSetupHook: add to addtional files to remove
Date: Mon, 29 Nov 2021 23:16:52 +0000
Message-ID: <147941.c982121010@nixpkgs.nixlore.dev>
In-Reply-To: <147941@nixpkgs.nixlore.dev>
References: <147941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147941#issuecomment-982121010
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have the desired effects:

```
Executing pythonNamespacesHook
Enforcing PEP420 namespace: paste
removed '/nix/store/pr5wbq1fywyvlv1ifs942ivyqn6wsmhq-python3.9-pastescript-3.2.1/lib/python3.9/site-packages/paste/../PasteScript-3.2.1-py3.9-nspkg.pth'
Finished executing pythonNamespacesHook
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
/nix/store/pr5wbq1fywyvlv1ifs942ivyqn6wsmhq-python3.9-pastescript-3.2.1
```
