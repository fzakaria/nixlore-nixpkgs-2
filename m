From: "jpas" <jpas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Thu, 10 Jun 2021 20:54:07 +0000
Message-ID: <124901.c859057860@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-859057860
X-GitHub-Login: jpas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying cause seems to be https://github.com/electron/electron/issues/28436, which should get fix in https://github.com/electron/electron/pull/29606.

@jmc-figueira 
>  I get a "Firefox is already running but is not responding" error when attempting to open any link.

Do you still get this error if you add `MOZ_DBUS_REMOTE=1` to your environment? 

edit: wrong link to pr.
