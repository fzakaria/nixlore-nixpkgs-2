From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: allow empty hash
Date: Fri, 21 May 2021 09:45:09 +0000
Message-ID: <122543.r665284479@nixpkgs.nixlore.dev>
In-Reply-To: <122543@nixpkgs.nixlore.dev>
References: <122543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122543#pullrequestreview-665284479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break everything since the file name will now be `patch`. You should only change the tmpname when hash is empty.
