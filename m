From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 17:31:39 +0000
Message-ID: <95226.c738913763@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738913763
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be stuck on
```
trying https://gitlab.com/api/v4/projects/veloren%2Fveloren/repository/archive.tar.gz?sha=96d68d9e542735c2596b4fa7e0ef600a7359c839
```

There's no reported progress, but maybe it is progressing and it just takes a _reeeaally_ long time. My network activity is mostly idle too, so I don't know what it's doing. I cancelled two or three times but I'll leave it for an hour or two this time.

Edit: Ok it finished. It's on to compiling now.

Edit2: 
```
$ file /nix/store/cddfcxdhfh5xp3xfb6xcdpr4nq3pysik-source/assets/voxygen/audio/ambient/wind.ogg
/nix/store/cddfcxdhfh5xp3xfb6xcdpr4nq3pysik-source/assets/voxygen/audio/ambient/wind.ogg: Ogg data, Vorbis audio, stereo, 44100 Hz, ~160000 bps, created by: Xiph.Org libVorbis I (1.3.3)
```
Still compiling, but that part's looking good.
