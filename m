From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 19
Date: Tue, 05 Jul 2022 19:12:30 +0000
Message-ID: <180260.c1175408028@nixpkgs.nixlore.dev>
In-Reply-To: <180260@nixpkgs.nixlore.dev>
References: <180260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180260#issuecomment-1175408028
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that [this blog post](https://www.electronjs.org/blog/s3-bucket-change) states that they migrated storage. So, I think the new url would be https://artifacts.electronjs.org/headers/dist/v19.0.7/node-v19.0.7-headers.tar.gz

Great find, thanks! Updated PR https://github.com/NixOS/nixpkgs/pull/180269 to include this change and electron_19 now provides the headers.
