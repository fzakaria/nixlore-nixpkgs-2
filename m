From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfreeaptx: fix build on darwin
Date: Fri, 20 May 2022 14:31:16 +0000
Message-ID: <173689.c1132966933@nixpkgs.nixlore.dev>
In-Reply-To: <173689@nixpkgs.nixlore.dev>
References: <173689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173689#issuecomment-1132966933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge such large rebuilds directly to master; watch ofBorg labels.  Workaround: PR https://github.com/NixOS/nixpkgs/pull/173775

EDIT: to be precise, we do it with some important security fixes etc. but that's not the case here.
