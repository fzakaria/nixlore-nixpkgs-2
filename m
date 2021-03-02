From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: 3.2.4 -> 4.0.0
Date: Tue, 02 Mar 2021 13:25:02 +0000
Message-ID: <114836.r601809563@nixpkgs.nixlore.dev>
In-Reply-To: <114836@nixpkgs.nixlore.dev>
References: <114836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114836#pullrequestreview-601809563
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (seehttps://github.com/NixOS/nixpkgs/pull/114836#issuecomment-788901690)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114836]$ ./results/bro/bin/zeek -r /home/nix-pkgs/test.pcapng | cat conn.log | head -n 10
#separator \x09
#set_separator  ,
#empty_field    (empty)
#unset_field    -
#path   conn
#open   2021-03-02-14-22-06
#fields ts      uid     id.orig_h       id.orig_p       id.resp_h       id.resp_p       proto   service duration        orig_bytes      resp_bytes      conn_state      local_orig      local_resp      missed_bytes   history orig_pkts       orig_ip_bytes   resp_pkts       resp_ip_bytes   tunnel_parents
#types  time    string  addr    port    addr    port    enum    string  interval        count   count   string  bool    bool    count   string  count   count   count   count   set[string]
1614691244.417665       CoBdgjcIpEswKRvGe       192.168.196.20  137     192.168.1.255   137     udp     dns     4.198226        400     0       S0      -       -       0       D       8       624     0     0-
1614691235.509158       C3DKm11qkohRorQica      0.0.0.0 68      255.255.255.255 67      udp     dhcp    -       -       -       S0      -       -       0       D       1       350     0       0       -
[...]
...ew/pr-114836]$ ./results/bro/bin/zeek -v
./results/bro/bin/zeek version 4.0.0
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
