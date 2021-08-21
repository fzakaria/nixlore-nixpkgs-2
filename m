From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea ssh with a custom domain
Date: Sat, 21 Aug 2021 07:16:56 +0000
Message-ID: <135034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135034
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting up gitea, perhaps we should add instructions on how to make ssh work with a custom domain ?
I've got `services.gitea.ssh.enable = true;`
and I've verified that I can clone a repo by using the IP address of the instance.
I can `git clone ssh://gitea@144.76.153.92:/happysalada/union.git`
however i've got it setup on a custom domain at git.union.rocks
for the love of me I can't figure out how to make `git clone ssh://gitea@git.union.rocks/happysalada/union.git`
Could it be a setting in the reverse proxy ?
I have to say I really don't know here.
I've also got
```
    domain = "git.union.rocks";
    rootUrl = "https://git.union.rocks";
    httpPort = 3030;
    httpAddress = "127.0.0.1";
    cookieSecure = true;
```
I'm happy to make a PR to add a section in the manual on gitea.

@disassembler @kolaente @ma27

(this is in no rush, I can continue using https)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135034
