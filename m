From: "JMartJonesy" <JMartJonesy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Sat, 02 Nov 2024 20:05:32 +0000
Message-ID: <174099.c2453113227@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-2453113227
X-GitHub-Login: JMartJonesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble following the current status of this issue. I am using NixOS with Hyprland and have gnome-keyring setup through home-manager. This was all in the attempt to fix an issue where 1Password can't save my 2FA token. The reason I am using the home-manager setup for gnome-keyring is so I can easily disable the ssh-agent used by gnome-keyring, using the components param, as I use the ssh-agent offered by 1Password. 

Is there any work around for using home-manager or is it only possible to setup gnome-kerying through NixOS?
