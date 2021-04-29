From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Thu, 29 Apr 2021 13:10:08 +0000
Message-ID: <119038.c829224456@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#issuecomment-829224456
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refactored the package using upstream's .deb. It would mean not building from source, but it's the most maintainable option. I'm only using the Java code and not any of the native libraries provided by upstream, since they would need a lot of patchelf-ing, and thus far it's working fine without them. Most likely the JRE is taking care of it. I going to test it some more before pushing it here.
