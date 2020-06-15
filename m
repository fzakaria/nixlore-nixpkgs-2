From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam: ability to calls an external command
Date: Mon, 15 Jun 2020 13:52:31 +0000
Message-ID: <90488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90488
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to receive an email notification for every successful login in a server by taking advantage of the `pam_exec` module.

An example setup is given on the webpage https://medium.com/@alessandrocuda/ssh-login-alerts-with-sendmail-and-pam-3ef53aca1381.

I managed to implement the setup on NixOS and I modified nixos/pam in order to do that.

I do not fully understanding the implications of the nixos/pam module. Also I would be glad to have feedback about the pull request that I will reference here in a few minutes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90488
