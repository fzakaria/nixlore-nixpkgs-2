From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: update payload request and URL of download
Date: Tue, 01 Aug 2023 20:44:54 +0000
Message-ID: <246074.c1661066408@nixpkgs.nixlore.dev>
In-Reply-To: <246074@nixpkgs.nixlore.dev>
References: <246074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246074#issuecomment-1661066408
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding today and it fails to build once again, blackmagic has reverted to the old host sw.blackmagicdesign.com instead of sw.cloud.blackmagicdesign.com. Maybe we should consider removing the host header from the second curl command as we are comparing against a hash anyway?
