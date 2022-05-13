From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn 3.11.1 couldn't find acceptable executables for nmcli
Date: Fri, 13 May 2022 17:23:22 +0000
Message-ID: <172831.c1126278332@nixpkgs.nixlore.dev>
In-Reply-To: <172831@nixpkgs.nixlore.dev>
References: <172831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172831#issuecomment-1126278332
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not able to reproduce this:
>
> ```
> > ./result/bin/protonvpn-cli
> 
> ProtonVPN CLI v3.11.1
> 
> For bugs and errors, please use the form https://protonvpn.com/support-form
> or send a report to support@protonvpn.com.
> 
> usage:  protonvpn-cli [--version | --help] <command>
> 
> commands:
>     login               Login with ProtonVPN credentials.
>     logout              Disconnect, remove ProtonVPN connection and logout.
>     c, connect          Connect to ProtonVPN.
>     d, disconnect       Disconnect from ProtonVPN.
>     s, status           Show connection status.
>     r, reconnect        Reconnect to previously connected server.
>     config              Configure user settings.
>     ks, killswitch      Configure Kill Switch settings.
>     ns, netshield       Configure NetShield settings.
> 
> optional arguments:
>     -h, --help          Display help message.
>     -v, --version       Display versions.
>     --get-logs          Get ProtonVPN logs.
> 
> examples:
>     protonvpn-cli login
>     protonvpn-cli login --help
>     protonvpn-cli logout
>     protonvpn-cli (c | connect)
>     protonvpn-cli (c | connect) --help
>     protonvpn-cli (d | disconnect)
>     protonvpn-cli (s | status)
>     protonvpn-cli (r | reconnect)
>     protonvpn-cli config
>     protonvpn-cli config --help
>     protonvpn-cli (-h | --help)
>     protonvpn-cli (-v | --version)
>     protonvpn-cli --get-logs
> ```
>
> I would believe it is because I have `nmcli` available on my system. I believe NetworkManager probably needs to be added to the buildInputs list. Are you able to try this @daanrs?

do `PATH= ./result/bin/protonvpn-cli`
