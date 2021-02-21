From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 21 Feb 2021 17:43:54 +0000
Message-ID: <102547.c782895596@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-782895596
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.3.21 really works a way better, but pipewire stopped to work in interactive shell, I can't even check version:
```
   pipewire --version
[W][000001001.182000][main.c:76 load_config()] daemon 0x7fff94eaccb0: error loading config '/etc/pipewire/pipewire.conf': No such file or directory
[E][000001001.182115][main.c:394 main()] failed to load config: No such file or directory
```

systemd service works somehow even though no path to config is specified in the unit :thinking:
