From: "Nukiloco" <Nukiloco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS with the Live CD to VirtualBox freezes
Date: Sun, 07 Aug 2022 14:02:13 +0000
Message-ID: <185422.c1207415198@nixpkgs.nixlore.dev>
In-Reply-To: <185422@nixpkgs.nixlore.dev>
References: <185422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185422#issuecomment-1207415198
X-GitHub-Login: Nukiloco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have somehow managed to get it to finally boot from the live cd. I'm not sure how since the configuration down below didn't work the last time. I guess you have to restart a few times before it works?

![S5nKIzhXjo](https://user-images.githubusercontent.com/16618467/183294406-165cad49-0339-4a40-b0e6-40e6d36f2026.png)
![GcD9daGTOp](https://user-images.githubusercontent.com/16618467/183294412-298b5661-a3dd-4254-b149-9a1f07af4e8f.png)
![SvwMNE0doc](https://user-images.githubusercontent.com/16618467/183294415-8958b7f6-8912-4c36-9d22-38557317e845.png)
![8EK5nXWUzM](https://user-images.githubusercontent.com/16618467/183294425-76c3d0ad-fe71-4758-8742-478e6ab97bd1.png)
![7DlNGb5WKL](https://user-images.githubusercontent.com/16618467/183294436-b7d3e5fa-a8a7-4edf-aac0-4138066d3d84.png)

aka I choose the debug option in the minimal iso and after waiting for a minute or two it booted up even though it didn't do this before? 🤔

All I know that I did different was change the RAM down to around 3 GB and keep resetting the VM a few times.
