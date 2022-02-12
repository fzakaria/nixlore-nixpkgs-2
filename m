From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib Qt backend does not work on Wayland
Date: Sat, 12 Feb 2022 16:36:08 +0000
Message-ID: <158806.c1037292391@nixpkgs.nixlore.dev>
In-Reply-To: <158806@nixpkgs.nixlore.dev>
References: <158806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158806#issuecomment-1037292391
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to use the Qt backend, for now, the only way is this workaround: [#80147 (comment)](https://github.com/NixOS/nixpkgs/issues/80147#issuecomment-784857897)

Thanks a lot, this works and I realize that this issue is a duplicate of #80147. For anyone stumbling upon this: Additionally to the comment one needs to add `qt5.qtwayland` as a `buildInput`.

Do you want me to close this issue, or do you want to continue the conversation here?
