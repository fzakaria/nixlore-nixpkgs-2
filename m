From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1: use newScope to create package set
Date: Fri, 22 Jan 2021 14:00:18 +0000
Message-ID: <110459.c765417868@nixpkgs.nixlore.dev>
In-Reply-To: <110459@nixpkgs.nixlore.dev>
References: <110459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110459#issuecomment-765417868
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think some time in the past came upon that the need for a `gst_all_1` has passed. It was really confusing to have old versions of gst as the top level attributes. I would be in favor of moving them all to top-level and keeping `gst_all_1` as an alias.
