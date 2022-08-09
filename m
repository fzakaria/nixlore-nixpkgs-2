From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Tue, 09 Aug 2022 09:12:16 +0000
Message-ID: <173108.c1209122044@nixpkgs.nixlore.dev>
In-Reply-To: <173108@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#issuecomment-1209122044
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remove `"WLR_RENDERER" = "pixman";` from the phosh.nix test, then this test passes on my pinebook-pro.

  Screenshots in `$out`
![01lockinfo](https://user-images.githubusercontent.com/61303/183611423-db387fc3-2190-4081-93b5-dac84beee066.png)
![02unlock](https://user-images.githubusercontent.com/61303/183611428-c4d35e80-1792-4aaf-b765-ec80b736ef86.png)
![03launcher](https://user-images.githubusercontent.com/61303/183611434-bd6e17cd-9f69-403b-bf49-5b3919caafcf.png)
![04settings](https://user-images.githubusercontent.com/61303/183611446-881a95db-8022-4c5f-ba19-7b79d18ecf10.png)
![05keyboard](https://user-images.githubusercontent.com/61303/183611456-b83cadee-26f7-4d26-9416-19cca90490a6.png)

I will re-run this a few times to check it's consistent.
