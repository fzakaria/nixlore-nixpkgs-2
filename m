From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 20 Nov 2023 11:56:15 +0000
Message-ID: <248972.c1818922678@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1818922678
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to run the gui, but I couldn't control anything: ![image](https://user-images.githubusercontent.com/7645711/284253677-f837cc0e-5236-4315-a664-ee96cadbdfa8.png)
> 
> Maybe my HW is not supported? I'm using a Framework laptop:

I think Coolercontrol is mostly made to support devices controlled by liquidctl (Mostly NZXT RGB and fan controllers). Perhaps you have to enable hwmon support in the settings, I don't know what the default is.

PS: Please post if the `sensors` command lists all your sensors to see if the drivers are active
