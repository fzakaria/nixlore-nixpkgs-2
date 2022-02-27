From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxGTK30: rewrite
Date: Sun, 27 Feb 2022 08:14:44 +0000
Message-ID: <157690.c1053341985@nixpkgs.nixlore.dev>
In-Reply-To: <157690@nixpkgs.nixlore.dev>
References: <157690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157690#issuecomment-1053341985
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, looks like it worked, now it fails on merging `staging-next` to `staging`. Conflicting between ee2f1269d0734cafb182dc90e2848e138855e698, a5eb7d85c83ba9e965daa8eca1fd420d835c7cfb and b7304edb3f9ef82474796438599471e375b40f2a. And 368ad4df2ea6900656287072d32fe9f0d22d9ec5.

**Edit:** Managed to resolve it in 1316edc465e
