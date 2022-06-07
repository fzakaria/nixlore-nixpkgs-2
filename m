From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws: EOL
Date: Tue, 07 Jun 2022 12:50:51 +0000
Message-ID: <176706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176706
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `aws` package isn't maintained anymore. The Nix pkg hasn't been updated in 3 years, the repo's last commit [is from over 1 year ago and states the package isn't actively developed](https://github.com/timkay/aws/commit/38ecb3a5bc6fbe8044a73d4495a4f670caf6ab14).

Most importantly, it's a source of confusion for people who actually want `awscli` or `awscli2` instead.

I believe it should be removed and replaced with an explicit `error` note that'll redirect users to `awscli`/`awscli2`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176706
