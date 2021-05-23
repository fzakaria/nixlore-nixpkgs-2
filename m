From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: validate kresd extraConfig syntax at build time
Date: Sun, 23 May 2021 14:01:50 +0000
Message-ID: <124155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124155
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm unfamiliar with lua and mistakenly used `#` to introduced comments, rebuilt and lost dns access. It's a bit annoying. Maybe the syntax could be checked for obvious mistakes at build time instead?


### Steps to reproduce

```nix
{
services.kresd = {
enable = true;
extraConfig = "# this is not a comment";
};
}
```


## Technical details

cc @vcunat as maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124155
