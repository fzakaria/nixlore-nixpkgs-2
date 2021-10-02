From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Qt 6
Date: Sat, 02 Oct 2021 21:35:53 +0000
Message-ID: <108008.c932823640@nixpkgs.nixlore.dev>
In-Reply-To: <108008@nixpkgs.nixlore.dev>
References: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008#issuecomment-932823640
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt 6.2 LTS is out...

The problem here is that there are not enough maintainers: there's not much to do about it.
Qt was updated to 5.15 more than 6 months after the release and was done mostly by a single person.
Updating Qt usually takes a lot of work, a major release will probably require to duplicate all the packages for the 34 modules, updating them and making sure all KDE and general Qt applications continue to work under the new version.
