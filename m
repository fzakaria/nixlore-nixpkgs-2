From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Sun, 07 Aug 2022 22:06:44 +0000
Message-ID: <173108.c1207493718@nixpkgs.nixlore.dev>
In-Reply-To: <173108@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#issuecomment-1207493718
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is passing:
* on x86_64 ofborg: https://github.com/NixOS/nixpkgs/pull/173108/checks?check_run_id=7687825361
* locally (tested via `nix-build . -A nixosTests.phosh`).

This is failing on aarch64 ofborg: https://logs.nix.ci/?key=nixos/nixpkgs.173108&attempt_id=455cc027-e508-480b-9d56-786702b17dd7

  Screenshots in `$out`
![01lockinfo](https://user-images.githubusercontent.com/61303/183312796-b240ccc2-a791-4902-9fd3-b8cd51a7cf9e.png)
![02unlock](https://user-images.githubusercontent.com/61303/183312798-d2886054-c1e9-414a-a21e-b3d17161dd61.png)
![03launcher](https://user-images.githubusercontent.com/61303/183312799-3368237f-ec8b-4f20-8100-1d986b3a4c20.png)
![04settings](https://user-images.githubusercontent.com/61303/183312800-392e0bce-f689-4dc1-b0cb-f2939bb6ae2f.png)
![05keyboard](https://user-images.githubusercontent.com/61303/183312802-ef196ff0-4d74-4442-8155-412d369ff54c.png)
