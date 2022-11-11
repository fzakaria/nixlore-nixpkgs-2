From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Fri, 11 Nov 2022 01:13:30 +0000
Message-ID: <189542.c1311108481@nixpkgs.nixlore.dev>
In-Reply-To: <189542@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#issuecomment-1311108481
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gradience seems to work as expected, but some images seem to be missing for me, such as this one: ![clip](https://user-images.githubusercontent.com/62124625/201153533-452d2eec-6737-4044-ada6-c6228be7faab.png)
> 
> Does this happen on your end?

No.

![image](https://user-images.githubusercontent.com/34962634/201238782-802219e9-7ba6-4077-812b-0318c94baa89.png)

What are the other images that are missing, if there's more?

In this case, according to the [source code](https://github.com/GradienceTeam/Gradience/blob/3793b8ec7a3de3745091d3622abdd48c5db5d17b/data/ui/no_plugin_window.blp), the shown window is using a pre-installed icon (`action-unavailable-symbolic`). This seems to be caused by missing icons on your system. I'm using GNOME with adwaita-icon-theme installed so this issue didn't pop up for me.
