From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: chef-workstation
Date: Mon, 25 Sep 2023 13:46:34 +0000
Message-ID: <222067.c1733746646@nixpkgs.nixlore.dev>
In-Reply-To: <222067@nixpkgs.nixlore.dev>
References: <222067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222067#issuecomment-1733746646
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @WolfangAukang ,

I managed to package `chef-workstation` for my personal use.

You can circumvent omnibus entirely by simply using [this Gemfile](https://github.com/chef/chef-workstation/blob/main/components/gems/Gemfile) . This is what omnibus itself uses to create chef-workstation .

I wanted to PR this package to nixpkgs, but unfortunately due to what I think are bugs in `rubyEnv` I could only get the package working with this  external [rubyEnv fork.](https://github.com/inscapist/ruby-nix). 

This said, here are the files I'm using to get a chef-workstation package:

https://gist.github.com/rafaelsgirao/48cbd9f9e4a71a095bb43c58dadc0188

Feel free attempt to package this on nixpkgs without relying on that external flake. And please mention me if you do :)
