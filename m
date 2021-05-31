From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Mon, 31 May 2021 08:36:54 +0000
Message-ID: <124567.c851320892@nixpkgs.nixlore.dev>
In-Reply-To: <124567@nixpkgs.nixlore.dev>
References: <124567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124567#issuecomment-851320892
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, interrupt the normal workflow and build just security patches (based atop master); then merge it to master (and staging-next) and resume the normal workflow.  Possible, just more expensive.  I think we've already done something similar in a few especially critical cases.
