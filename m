From: "shmu26" <shmu26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: handbrake: cant build its ffmpeg
Date: Thu, 13 Jun 2024 10:05:45 +0000
Message-ID: <211297.c2165202549@nixpkgs.nixlore.dev>
In-Reply-To: <211297@nixpkgs.nixlore.dev>
References: <211297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211297#issuecomment-2165202549
X-GitHub-Login: shmu26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a similar error, after running a channel update on the unstable channel.

```
`ERROR: xevd >= 0.4.1 not found using pkg-config

If you think configure made a mistake, make sure you are using the latest
version from Git.  If the latest version fails, report the problem to the
ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.libera.chat.
Include the log file "ffbuild/config.log" produced by configure as this will help
solve the problem.
error: builder for '/nix/store/lyfnfmviqby51zksk6z466pdmkqbm04h-ffmpeg-full-7.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/64ng1kjiz2lc8aqgyri28vs87dzfzrhj-handbrake-1.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cdmnj0s57wj0q4vgrhydmvv7yby2lmxv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qbwvnjilsbcg2xajj3ksqi661m754y4l-nixos-system-nixos-24.11pre638038.57d6973abba7.drv' failed to build
`
```
