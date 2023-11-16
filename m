From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Thu, 16 Nov 2023 21:31:07 +0000
Message-ID: <257225.c1815346071@nixpkgs.nixlore.dev>
In-Reply-To: <257225@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#issuecomment-1815346071
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
server # [    6.345806] ejabberdctl[775]: {"Kernel pid terminated",application_controller,"{application_start_failure,kernel,{{shutdown,{failed_to_start_child,net_sup,{shutdown,{failed_to_start_child,auth,{\"Failed to create cookie file '/var/lib/ejabberd/.erlang.cookie': eacces\",[{auth,init_no_setcookie,0,[{file,\"auth.erl\"},{line,313}]},{auth,init,1,[{file,\"auth.erl\"},{line,165}]},{gen_server,init_it,2,[{file,\"gen_server.erl\"},{line,423}]},{gen_server,init_it,6,[{file,\"gen_server.erl\"},{line,390}]},{proc_lib,init_p_do_apply,3,[{file,\"proc_lib.erl\"},{line,226}]}]}}}}},{kernel,start,[normal,[]]}}}"}
server # [    6.353450] ejabberdctl[775]: Kernel pid terminated (application_controller) ({application_start_failure,kernel,{{shutdown,{failed_to_start_child,net_sup,{shutdown,{failed_to_start_child,auth,{"Failed to create cookie file '/var/lib/ejabberd/.erlang.cookie': eacces",[{auth,init_no_setcookie,0,[{file,"auth.erl"},{line,313}]},{auth,init,1,[{file,"auth.erl"},{line,165}]},{gen_server,init_it,2,[{file,"gen_server.erl"},{line,423}]},{gen_server,init_it,6,[{file,"gen_server.erl"},{line,390}]},{proc_lib,init_p_do_apply,3,[{file,"proc_lib.erl"},{line,226}]}]}}}}},{kernel,start,[normal,[]]}}})
server # [    6.359336] ejabberdctl[775]:
server # [    6.381769] dhcpcd[593]: eth0: soliciting an IPv6 router
server # [    6.457048] ejabberdctl[775]: Crash dump is being written to: /var/log/ejabberd/erl_crash_20231116-133120.dump...done
server # [    6.462938] systemd[1]: ejabberd.service: Main process exited, code=exited, status=1/FAILURE
server # [    6.883486] ejabberd-post-start[750]: /nix/store/kfpjq5rf5vdjqvvy4mlk5j4ikc8lzafl-unit-script-ejabberd-post-start/bin/ejabberd-post-start: line 4: kill: (749) - No such process
server # [    6.887095] systemd[1]: ejabberd.service: Control process exited, code=exited, status=1/FAILURE
server # [    6.888973] systemd[1]: ejabberd.service: Failed with result 'exit-code'.
server # [    6.892143] systemd[1]: Failed to start ejabberd server.
server # [    6.892895] systemd[1]: ejabberd.service: Consumed 1.230s CPU time, no IO, received 3.3K IP traffic, sent 3.4K IP traffic.
```

these should be the relevant lines
