From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: init at 3.88.4
Date: Fri, 08 Oct 2021 10:38:59 +0000
Message-ID: <139454.c938537700@nixpkgs.nixlore.dev>
In-Reply-To: <139454@nixpkgs.nixlore.dev>
References: <139454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139454#issuecomment-938537700
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue is that their AppImage download link goes directly to the release version (no version is specified on the URL), which makes it troublesome if there is an update.

Uff. This essentually breaks the reproducibility. I don't think it should be added in such a state.

... A darn shame. Were you able to make any progress building from source?

EDIT: Oh, it already got merged. Won't the derivation break once a new release is made? This would undermine rollbacks too.
