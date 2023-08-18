From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Fri, 18 Aug 2023 09:27:25 +0000
Message-ID: <249502.c1683629340@nixpkgs.nixlore.dev>
In-Reply-To: <249502@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#issuecomment-1683629340
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I thinks that a better API might look like: [...]

Fully agree, I'll refactor this.

> And as there are various influxdb modules for ansible (https://docs.ansible.com/ansible/latest/collections/community/general/influxdb_database_module.html), we can generate a ansible-playbook to carry out the actual operation.

I fear that is a module for influx v1 not v2. I've also searched for alternatives, but I cannot find any that support provisioning remotes, replications or authentication tokens.
