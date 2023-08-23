From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Wed, 23 Aug 2023 11:56:42 +0000
Message-ID: <250953.c1689829414@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#issuecomment-1689829414
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get

```
       last 10 log lines:                                                                                                                                      
       >   File "/build/source/gramps/cli/arghandler.py", line 187, in __init__                                                                                
       >     self.open = self.__handle_open_option(parser.open, parser.create)                                                                                 
       >   File "/build/source/gramps/cli/arghandler.py", line 237, in __handle_open_option                                                                    
       >     db_path, title = self.dbman.create_new_db_cli(title=value,                                                                                        
       >   File "/build/source/gramps/cli/clidbman.py", line 288, in create_new_db_cli                                                                         
       >     os.mkdir(new_path)                                                                                                                                
       > FileNotFoundError: [Errno 2] No such file or directory: '/homeless-shelter/.gramps/grampsdb/64e5f3c9'                                                 
       > ------------------------------------------------------------                                                                                          
       > *** End of stdout                                                                                                                                     
       > ERROR: Unit test failure. 
```
