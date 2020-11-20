From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible 2.10 fails to parse existing playbook
Date: Fri, 20 Nov 2020 20:15:45 +0000
Message-ID: <104295.c731386164@nixpkgs.nixlore.dev>
In-Reply-To: <104295@nixpkgs.nixlore.dev>
References: <104295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104295#issuecomment-731386164
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU this is not a packaging bug. See https://docs.ansible.com/ansible/2.10/collections/ansible/posix/authorized_key_module.html vs https://docs.ansible.com/ansible/2.9/collections/ansible/posix/authorized_key_module.html, in 2.10 you seem to have to use `ansible.posix.authorized_key`. Ansible 2.9 appears still supported, so it's fine to keep it in the package set, so I don't see anything to do here.
