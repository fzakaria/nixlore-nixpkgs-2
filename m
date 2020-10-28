From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Wed, 28 Oct 2020 15:01:02 +0000
Message-ID: <101186.c717992669@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-717992669
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this? When starting with `QT_XCB_GL_INTEGRATION=none` qutebrowser can't play any sound, log:
```
ALSA lib pcm.c:2651:(snd_pcm_open_conf) Either /nix/store/fpi3ni1b0w3mc98mcp1qdanwqj1v19n5-alsa-plugins-1.2.2/lib/alsa-lib/libasound_module_pcm_pulse.so cannot be opened or _snd_pcm_pulse_open was not defined inside
[4557:4557:1028/161505.184655:ERROR:alsa_util.cc(204)] PcmOpen: default,No such device or address
```
