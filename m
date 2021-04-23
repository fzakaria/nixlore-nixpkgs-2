From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Fri, 23 Apr 2021 21:36:00 +0000
Message-ID: <118377.c825937692@nixpkgs.nixlore.dev>
In-Reply-To: <118377@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#issuecomment-825937692
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built it on my Arch system with Nix installed like this:
> 
> `nix build github:nixinator/nixpkgs/methane#methane`
> 
> then tried to run the result and got the following:
> 
> ```
> matthew@thinkpad ~ $ /home/matthew/result/bin/methane 
> ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/xn51dcfnjjy402b9pv89ndgnrnxf3pkb-alsa-lib-1.2.4/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
> terminate called after throwing an instance of 'std::system_error'
>   what():  Invalid argument
> Aborted (core dumped)
> ```
> 
> Additionally, `nix run` doesn't execute the program:
> 

The pname can be fixed , nix run expects pname to the the name of the executable in the bin/ . I'm not sure why it's crashing on Arch...i did all my testing on NixOS. No methane for you... thanks for testing! Perhaps it's having problems after i rebased to stable.
