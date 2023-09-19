From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix javascript evaluation
Date: Tue, 19 Sep 2023 13:22:00 +0000
Message-ID: <246830.c1725510660@nixpkgs.nixlore.dev>
In-Reply-To: <246830@nixpkgs.nixlore.dev>
References: <246830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246830#issuecomment-1725510660
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhendric i got maptool to compile on my nixos machine, i would like to have a source derivation but i see the perl scripts on other gradle builds and wow that looks painful, the process is quite simple 
you compile protobuf 1.20.0, patch the build.gradle to look for it in path, and then you use a temurin20 with access to javafx, just don't forget to override the jdk in gradle as it uses its own jdk instead of reading JAVA_HOME, i am sending a message here as github doesn't allow DMs do you have anyother method of contact to possibly discuss a maptool source derivation?
