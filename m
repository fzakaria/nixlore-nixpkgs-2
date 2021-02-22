From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3629
Date: Mon, 22 Feb 2021 16:44:33 +0000
Message-ID: <112909.c783509466@nixpkgs.nixlore.dev>
In-Reply-To: <112909@nixpkgs.nixlore.dev>
References: <112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112909#issuecomment-783509466
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not certain be it looks like it would be `engines.vscode` in `/nix/store/xxxx-vscode-extensions/share/vscode/extensions/ms-vsliveshare.vsliveshare/package.json`:

```json
{
  "...": {},
  "engines": {
    "vscode": "^1.40.0"
  },
  "...": {},
}
```
