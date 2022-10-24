From: "mathiascode" <mathiascode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicotine-plus: 3.2.4 -> 3.2.6
Date: Mon, 24 Oct 2022 13:27:32 +0000
Message-ID: <190262.c1289035091@nixpkgs.nixlore.dev>
In-Reply-To: <190262@nixpkgs.nixlore.dev>
References: <190262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190262#issuecomment-1289035091
X-GitHub-Login: mathiascode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can tell some stupid initialization error is coming up out of GTK and Nicotine catches it and prints the string "Cannot find GTK 3, please install it". What is happening here is something is breaking and the Python developer is blaming the user and taking no responsibility.

These are the possible reasons PyGObject provides: https://github.com/GNOME/pygobject/blob/4b421597d1885c725cbcdd44c4d04277454bee85/gi/__init__.py#L114-L130

Perhaps this is issue https://github.com/NixOS/nixpkgs/issues/56943? The solution is mentioned here: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1241385532
