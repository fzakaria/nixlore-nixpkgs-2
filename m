From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.46.6 -> 1.47.0
Date: Thu, 22 Jun 2023 07:38:54 +0000
Message-ID: <229454.c1602162095@nixpkgs.nixlore.dev>
In-Reply-To: <229454@nixpkgs.nixlore.dev>
References: <229454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229454#issuecomment-1602162095
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for kernels, the feature (orphan_file) is said to be first supported in 5.15.  We default to 6.1 in NixOS 23.05 already, but I'm still a little afraid for usability of older kernels we have, especially as this thing behaves relatively impurely.
