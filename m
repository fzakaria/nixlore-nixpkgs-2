From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skrooge cannot import using woob
Date: Sat, 23 Mar 2024 14:34:27 +0000
Message-ID: <182627.c2016511525@nixpkgs.nixlore.dev>
In-Reply-To: <182627@nixpkgs.nixlore.dev>
References: <182627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182627#issuecomment-2016511525
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
; woob bank                                                                                                          # took 4s zsh 
Welcome to bank v3.6

Copyright(C) 2010-2024 Romain Bignon, Christophe Benz
This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Lesser General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

Type "help" to display available commands.

Loaded backends: n26

bank> list
                 Account                     Balance    Coming 
------------------------------------------+----------+----------
2024-03-23 15:32:31,635:WARNING:urllib3.connectionpool:3.6:connectionpool.py:871:urlopen Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7f8e8ee04050>: Failed to resolve 'api.tech26.global' ([Errno -2] Name or service not known)")': /oauth2/token
2024-03-23 15:32:31,636:WARNING:urllib3.connectionpool:3.6:connectionpool.py:871:urlopen Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7f8e8ee06350>: Failed to resolve 'api.tech26.global' ([Errno -2] Name or service not known)")': /oauth2/token
Bug(n26): HTTPSConnectionPool(host='api.tech26.global', port=443): Max retries exceeded with url: /oauth2/token (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7f8e8ee040d0>: Failed to resolve 'api.tech26.global' ([Errno -2] Name or service not known)"))
(If --auto-update is passed on the command-line, new versions of the module will be checked automatically)
Use "logging debug" option to print backtraces.
------------------------------------------+----------+----------
```
so I don't think that I can yet control if this has been fixed sorry.
