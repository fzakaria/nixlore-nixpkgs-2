From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: init at 0.5.2
Date: Mon, 08 Feb 2021 00:20:14 +0000
Message-ID: <112346.r585101310@nixpkgs.nixlore.dev>
In-Reply-To: <112346@nixpkgs.nixlore.dev>
References: <112346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112346#pullrequestreview-585101310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and shell completion under zsh works:

```
 ~ ▓▒░ upterm                                       
help     -- Help about any command
host     -- Host a terminal session
proxy    -- Proxy a terminal session over WebSocket
session  -- Display session
upgrade  -- Upgrade the CLI
version  -- Show version
 ~ ▓▒░ upterm host -                                                                                       
--authorized-key  -a  -- an authorized_keys file that lists public keys that are permitted to connect.     
--force-command   -f  -- force execution of a command and attach its input/output to client's.             
--help            -h  -- help for host                                                                     
--known-hosts         -- a file contains the known keys for remote hosts (required).                       
--private-key     -i  -- private key for public key authentication against the upterm server (required).   
--read-only       -r  -- host a read-only session. Clients won't be able to interact.                      
--server              -- upterm server address (required), supported protocols are shh, ws, or wss.        
```

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
