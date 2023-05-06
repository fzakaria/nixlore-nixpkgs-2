From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with wireshark package
Date: Sat, 06 May 2023 21:01:38 +0000
Message-ID: <227512.c1537222805@nixpkgs.nixlore.dev>
In-Reply-To: <227512@nixpkgs.nixlore.dev>
References: <227512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227512#issuecomment-1537222805
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because you have installed two conflicting Wireshark versions versions:
> 
> > 1a. `programs.wireshark.enable = true;`
> > 1b. `enviroment.systemPackages = with pkgs; [ wireshark ];`

this is workaround to run wireshark withou root
![Screenshot from 2023-05-06 23-00-18](https://user-images.githubusercontent.com/23100970/236646399-2335c83b-f1ca-4396-ab92-72a8dc7f6f10.png)

output without programs.wireshark.enable = true
(group is removed and wireshark can't be started by regular user)
