From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Thu, 28 Oct 2021 11:20:00 +0000
Message-ID: <143272.c953750455@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-953750455
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your answer. How can I find a list of valid `defaultSession`? I tried to put an absurd value but it does not give any error. In my case I'm running sddm, plasma5 and x11.

Concerning the clock, I'm not sure what I've that you don't. If it helps, the language of the system is french `i18n.defaultLocale = "fr_FR.UTF-8";`. and in X11 my clock looks like:

![image](https://user-images.githubusercontent.com/2164118/139246380-c8354179-7d2b-4469-b2f0-ddd084b614f4.png)

The `0 %2` is replaced with octobre, so that's why I'm thinking it may be linked with the language.
