From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus emoji picker
Date: Thu, 11 Nov 2021 23:35:44 +0000
Message-ID: <98148.c966700971@nixpkgs.nixlore.dev>
In-Reply-To: <98148@nixpkgs.nixlore.dev>
References: <98148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98148#issuecomment-966700971
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sc --user status  app-ibus\x2ddaemon@autostart.service                                                                                                                                                                                                           
Unit app-ibusx2ddaemon@autostart.service could not be found.
sc cat --user app-ibus\x2ddaemon@autostart.service                                                                                                                                                                                                               
No files found for app-ibusx2ddaemon@autostart.service.

```
Despite  the fact the same unit can be found with `sc list-unit-files --user`  as generated unit.
