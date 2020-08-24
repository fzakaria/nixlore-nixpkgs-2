From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassx-community: Text and images are cut-off
Date: Mon, 24 Aug 2020 16:07:02 +0000
Message-ID: <95749.c679219572@nixpkgs.nixlore.dev>
In-Reply-To: <95749@nixpkgs.nixlore.dev>
References: <95749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95749#issuecomment-679219572
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the closest i got by bisecting:
good: 50c060d13dc55b673435f05119c968720c97b0c5
bad:   67af42e35ff6e233f301bdd26c774cef1c236025

So probably the commit d4c607aa715086f265f7a711c9dcb9e90a063a92 which updates qt5 from 5.12.7 to 5.14.2 broke keepassxc for me.
