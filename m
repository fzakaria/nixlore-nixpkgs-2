From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3629
Date: Mon, 22 Feb 2021 16:50:56 +0000
Message-ID: <112909.c783513699@nixpkgs.nixlore.dev>
In-Reply-To: <112909@nixpkgs.nixlore.dev>
References: <112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112909#issuecomment-783513699
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might also get some idea looking at the extension's own dependencies (`dependencies` and `devDependencies`) still in the `package.json` file:

```json
{
  "...": {},
  "dependencies": {
    "vscode-debugprotocol": "1.33.0",
    "vscode-extension-telemetry": "0.1.6",
    "vscode-languageserver-protocol": "^3.15.3",
  },
  "devDependencies": {
    "@types/vscode": "1.33.0",
  },
  "...": {}
}
```

(excerpt from the c# extension this time).
