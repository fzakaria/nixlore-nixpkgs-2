From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix lvm2 sd stage 1 tests
Date: Sat, 06 May 2023 16:35:54 +0000
Message-ID: <230366.c1537177720@nixpkgs.nixlore.dev>
In-Reply-To: <230366@nixpkgs.nixlore.dev>
References: <230366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230366#issuecomment-1537177720
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Is it possible to make it not build the store image at all? Even with `useNixStoreImage = false`, it still builds one.

fwiw, this is why I think we shouldn't be using a store image by default with `useBootLoader = true`. It's good to be able to do that, but aren't there other tests that assume the root disk is an empty image and can therefore be trivially replaced?
