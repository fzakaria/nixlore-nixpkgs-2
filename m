From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: enable BPF_LSM
Date: Thu, 11 Nov 2021 11:39:16 +0000
Message-ID: <144227.c966233037@nixpkgs.nixlore.dev>
In-Reply-To: <144227@nixpkgs.nixlore.dev>
References: <144227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144227#issuecomment-966233037
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see how this could be used for container security policies - but I have not seen any mainstream container runtimes using it yet (I guess because it's still quite fresh?)

You're right. It's still very new and there have been some research projects that use this (eg https://github.com/willfindlay/bpfcontain-rs/) but no mainstream container runtimes use it yet.
