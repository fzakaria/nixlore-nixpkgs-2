From: "lkupcsik" <lkupcsik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_rstudio-server_2022.07.1+554_=E2=86=92_2023.06.?= =?utf-8?q?0+421?=
Date: Thu, 15 Jun 2023 08:04:09 +0000
Message-ID: <237878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237878
X-GitHub-Login: lkupcsik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: rstudio-server
- Latest released version: 2023.06.0+421

- Current version on the unstable channel: 2022.07.1+554
- Current version on the stable/release channel: 2022.07.1+554

- [x ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@cfhammill @ciil 

Warning message:
R graphics engine version 16 is not supported by this version of RStudio. The **Plots tab will be disabled** until a newer version of RStudio is installed. 

And the Plots tab is disabled indeed. It prints to pdf by default. Quarto requires newer version also.

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237878
