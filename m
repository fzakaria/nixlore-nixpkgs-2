From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: no longer reproducible
Date: Wed, 17 May 2023 14:19:45 +0000
Message-ID: <227800.c1551487822@nixpkgs.nixlore.dev>
In-Reply-To: <227800@nixpkgs.nixlore.dev>
References: <227800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227800#issuecomment-1551487822
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening -- tested on staging-next, the BTF issue is fixed and the diff is significantly cleaner than before, but there's still a bzImage diff due to two 20 bytes fields in .rodata (which I presume to be SHA1 build-ids).

![image](https://github.com/NixOS/nixpkgs/assets/202798/02944047-2e97-4ad3-9985-9394fd3bcf24)
