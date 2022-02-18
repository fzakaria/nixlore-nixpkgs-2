From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.171.1 -> 2.204.2
Date: Fri, 18 Feb 2022 21:35:33 +0000
Message-ID: <158049.r887777397@nixpkgs.nixlore.dev>
In-Reply-To: <158049@nixpkgs.nixlore.dev>
References: <158049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158049#pullrequestreview-887777397
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It crashes on startup
```session
$ ./results/fastlane/bin/fastlane
Traceback (most recent call last):
        3: from /nix/store/w85ia70nxi7sabxipw6d84haiyr07hwc-fastlane-2.204.2-gems/bin/fastlane:19:in `<main>'
        2: from /nix/store/j6nzx7mn1y2irr6swbgc18dh1xli8svz-bundler-2.3.6/lib/ruby/gems/2.7.0/gems/bundler-2.3.6/lib/bundler.rb:153:in `setup'
        1: from /nix/store/j6nzx7mn1y2irr6swbgc18dh1xli8svz-bundler-2.3.6/lib/ruby/gems/2.7.0/gems/bundler-2.3.6/lib/bundler/runtime.rb:13:in `setup'
/nix/store/j6nzx7mn1y2irr6swbgc18dh1xli8svz-bundler-2.3.6/lib/ruby/gems/2.7.0/gems/bundler-2.3.6/lib/bundler/definition.rb:397:in `ensure_equivalent_gemfile_and_lockfile': You are trying to install in deployment mode after changing (Bundler::ProductionError)
your Gemfile. Run `bundle install` elsewhere and add the
updated ../../../../../nix/store/mb0qvh79hg2inq4148pddnwp11j0zrxa-gemfile-and-lockfile/Gemfile.lock to version control.

If this is a development machine, remove the /nix/store/mb0qvh79hg2inq4148pddnwp11j0zrxa-gemfile-and-lockfile/Gemfile freeze 
by running ``.

The dependencies in your gemfile changed

You have added to the Gemfile:
* fastlane

You have deleted from the Gemfile:
* fastlane (= 2.204.2)
```
