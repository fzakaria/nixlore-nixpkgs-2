From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.8.4 -> 14.9.1
Date: Tue, 22 Mar 2022 18:13:15 +0000
Message-ID: <165309.c1075466469@nixpkgs.nixlore.dev>
In-Reply-To: <165309@nixpkgs.nixlore.dev>
References: <165309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165309#issuecomment-1075466469
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS test failed with:

```
mak@build-worker-01:~/nixpkgs $ nix build -f nixos/tests/gitlab.nix 
builder for '/nix/store/27c5v3fxnsk8w4g07jg3si3sbvi54las-gitaly-14.9.0.drv' failed with exit code 1; last 10 log lines:
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/smarthttp_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/smarthttp_pb.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/smarthttp_services_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/smarthttp_services_pb.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/ssh_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/ssh_pb.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/ssh_services_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/ssh_services_pb.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/transaction_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/transaction_pb.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/transaction_services_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/transaction_services_pb.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/version.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/version.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/wiki_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/wiki_pb.rb'
  '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/proto/gitaly/wiki_services_pb.rb' -> '/nix/store/ixg5cm0jrzqjkhgby5y2p0m2q4kp2dl2-gitaly-14.9.0-ruby/proto/gitaly/wiki_services_pb.rb'
  cp: cannot stat '/nix/store/bq37vh3r6zqi1skhg8hswnqxa90ccird-source/ruby/git-hooks': No such file or directory
cannot build derivation '/nix/store/vh2pyhbznvamsq7xxh5xlkjfbhs4ang8-gitlab-config.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nsj0wfac59rbrjw7f2i0g35pdc5wdicv-unit-gitaly.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8z6ad3ib79g8nqd9p4mffz02p8qp8a2a-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jf56503g9v3r2j75dd7wgf3jwvzn5w3f-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wry241pvsn18his6jspsz0m74r3xphfm-nixos-system-gitlab-22.05pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8wayfdb3z33rdfip3nsyzz56k3qk5wfz-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/db7l8iylvch38rixz2ji9cikbhgxdy2g-nixos-test-driver-gitlab.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/llhv6vlacdzf19z9hj9v0vyxbzjfwjgd-vm-test-run-gitlab.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/llhv6vlacdzf19z9hj9v0vyxbzjfwjgd-vm-test-run-gitlab.drv' failed
```
