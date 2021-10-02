From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Sat, 02 Oct 2021 01:03:53 +0000
Message-ID: <137870.c932652294@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-932652294
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing that from stage2 makes it fail.
I've tried modifying the allowedRequisites to add the `.out` at the end, but no matter what I do, I couldn't get it to work.
It looks that stage2 reference is needed.
