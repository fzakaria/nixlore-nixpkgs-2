From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Wed, 21 Oct 2020 15:57:16 +0000
Message-ID: <98405.c713679211@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-713679211
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just updated my config to use the pull request. `flutter run` works without any issues for me. Note  that I'm running Nix on my Ubuntu box, and everything related to Android tools is downloaded through Android Studio and lies within `$home/Android/`. 

However, @ericdallo, it seems like Dart is failing. For instance running `dart help` gives me the error: 
> Unable to find DartDev snapshot.

It this something you bumped into when working on this PR?
