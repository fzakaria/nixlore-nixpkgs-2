From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Mon, 21 Jun 2021 18:13:47 +0000
Message-ID: <127456.c865243218@nixpkgs.nixlore.dev>
In-Reply-To: <127456@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#issuecomment-865243218
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now there are two ways to approach this. Java 8 could simply be the default and everything would mostly work out of the box except for Minecraft 1.17 (and its snapshots)+, however this could be confusing to people less "in the know" about java versions and minecraft versions. I think it might be more reasonable to set java 16 by default (this will likely require an extra patch on top of MultiMC because this doesn't seem configurable at all) which would allow Minecraft 1.17 to run as well as most older versions except whatever modded stuff breaks on Java >8. For those cases, more technical modding users could simply change the java version of their modded instances to Java 8.
> 

I think the second one might be better as there is some weird forge instances which probably require Java 8. Updated multimc to latest commit and added patch to use latest java. They used to sort versions before listing on UI so I just reversed it.
