From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible broken due to cffi package mismatch
Date: Tue, 21 Sep 2021 18:31:01 +0000
Message-ID: <138715.c924252161@nixpkgs.nixlore.dev>
In-Reply-To: <138715@nixpkgs.nixlore.dev>
References: <138715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138715#issuecomment-924252161
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to work fine now that your changes have been merged into `nixos-21.05`:
```
 > ansible --version
ansible [core 2.11.5] 
  config file = /home/jakubgs/work/infra-nimbus/ansible.cfg
  configured module search path = ['/home/jakubgs/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /etc/profiles/per-user/jakubgs/lib/python3.8/site-packages/ansible
  ansible collection location = /home/jakubgs/.ansible/collections:/usr/share/ansible/collections
  executable location = /nix/store/b113v0hx9n393z7bknmnljvq6inv8hv5-python3.8-ansible-core-2.11.5/bin/ansible
  python version = 3.8.11 (default, Jun 28 2021, 10:57:31) [GCC 10.3.0]
  jinja version = 2.11.3
  libyaml = Tru
```
