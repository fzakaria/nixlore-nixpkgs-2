From: "jmperro" <jmperro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Mon, 25 Mar 2024 04:35:22 +0000
Message-ID: <231038.c2017193432@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-2017193432
X-GitHub-Login: jmperro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Folks. Its better to use `openconnect` instead of `openfortivpn`:
> 
> 1. CLI way:
> 
> ```shell
> echo $vpn_password | sudo openconnect --prot=your-gateway.domain.net:443 -u user@domain.net --passwd-on-stdin
> ```
> 
> 3. GUI way (NetworkManager): chose `openconnect`
>    ![image](https://private-user-images.githubusercontent.com/54742172/292671975-0421726a-f62d-42a7-b0fb-5eccbea8503f.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTEzNDE0NTcsIm5iZiI6MTcxMTM0MTE1NywicGF0aCI6Ii81NDc0MjE3Mi8yOTI2NzE5NzUtMDQyMTcyNmEtZjYyZC00MmE3LWIwZmItNWVjY2JlYTg1MDNmLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDAzMjUlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwMzI1VDA0MzIzN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTI2YmM3YWQwNDc4NzdmYzUxMWZlZjVmNmVkZjdlZDAyYmFhNGUzNmRkZTVjNjVlNWFkMDMyMmI1ZjQyZjdhMzkmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.xJz9pH-ey05it485Ew-8bBtQ_dj33Su9UncRuZBAg8E)
>    ![image](https://private-user-images.githubusercontent.com/54742172/292672020-87b97f4b-5c88-4140-a4f1-6d3ba9709843.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTEzNDE0NTcsIm5iZiI6MTcxMTM0MTE1NywicGF0aCI6Ii81NDc0MjE3Mi8yOTI2NzIwMjAtODdiOTdmNGItNWM4OC00MTQwLWE0ZjEtNmQzYmE5NzA5ODQzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDAzMjUlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwMzI1VDA0MzIzN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTEwZGY0Y2NiZTYwNGRiYmEwY2YyYWRjZTAyZmZlNzg3OWIyNDcyNzM0ZjczMzZmNTZkNTI4ZTliM2U2ZmFkYWMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.VkjH987p_XRTLX01oOjHEPNHyJ77Ui7MEFAqSpxCOLY)

This is working perfectly!
Thanks @sgremyachikh !
