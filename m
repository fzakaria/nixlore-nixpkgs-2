From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Tue, 24 May 2022 14:00:09 +0000
Message-ID: <174099.c1135967753@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1135967753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to create a new keyring, after entering the keyring name, I get a password prompt from GNOME Shell (triggered by `org.gnome.keyring.SystemPrompter` D-Bus service from `gcr` package). If I cancel the prompt, I get “No such secret collection at path”. So perhaps your system is not able to display the password prompt for some reason, making libsecret fail to create the keyring?
