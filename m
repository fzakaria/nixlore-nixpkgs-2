From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio, rstudio-server: should they be able to knit markdown files out-of-the-box?
Date: Wed, 03 Aug 2022 20:17:25 +0000
Message-ID: <185048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185048
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Stock `rstudio{,-server}` can't knit Rmarkdown files due to missing Pandoc as well as various R packages (knitr, etc.).  Normally the user gets a dialog offering to install these (except Pandoc) but this of course installs in the user's home directory rather than using Nix-managed packages.  Should these be additional packages be available by default?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p rstudio`
2. `rstudio`
3. create a R markdown file
4. click `knit`

### Notify maintainers

@cfhammill @ciil @jbedo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185048
